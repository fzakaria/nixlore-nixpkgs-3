From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang R18-20: updates
Date: Sun, 25 Mar 2018 11:15:56 +0000
Message-ID: <37580.c375962618@nixpkgs.nixlore.dev>
In-Reply-To: <37580@nixpkgs.nixlore.dev>
References: <37580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37580#issuecomment-375962618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37580&attempt_id=646628b5-c6f8-4ff3-be21-0d55b0373fd6)

Attempted: erlangR18, erlangR19, erlangR20

Partial log (click to expand)
```
 ERLC   ../ebin/xmerl_xpath.beam
 ERLC   ../ebin/xmerl_xsd.beam
 ERLC   ../ebin/log_mf_h.beam
 ERLC   ../ebin/maps.beam
 ERLC   ../ebin/math.beam
 ERLC   ../ebin/ms_transform.beam
 ERLC   ../ebin/otp_internal.beam
building of '/nix/store/fr1h0lsmj3cgffxs7kwi8gp7y688hd92-erlang-19.3.6.6.drv' timed out after 1800 seconds
building of '/nix/store/ma5z4mzqsskdkjysxr6rfqgzjbsfc7yv-erlang-20.3.1.drv' timed out after 1800 seconds
[31;1merror:[0m build of '/nix/store/0953ab75cy8480i5rdlc6510s8qkmw0d-erlang-18.3.4.8.drv', '/nix/store/fr1h0lsmj3cgffxs7kwi8gp7y688hd92-erlang-19.3.6.6.drv', '/nix/store/ma5z4mzqsskdkjysxr6rfqgzjbsfc7yv-erlang-20.3.1.drv' failed
```
