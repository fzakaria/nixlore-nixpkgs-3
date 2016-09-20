From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler tries to write to nix store
Date: Tue, 20 Sep 2016 14:45:05 +0000
Message-ID: <18784.c248323041@nixpkgs.nixlore.dev>
In-Reply-To: <18784@nixpkgs.nixlore.dev>
References: <18784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18784#issuecomment-248323041
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that worked with:

```
Fetching: jsonpp-1.2.1.gem (100%)
WARNING:  You don't have /home/philipp/.gem/ruby/2.3.0/bin in your PATH,
          gem executables will not run.
Successfully installed jsonpp-1.2.1
Parsing documentation for jsonpp-1.2.1
Installing ri documentation for jsonpp-1.2.1
Done installing documentation for jsonpp after 0 seconds
1 gem installed
```
