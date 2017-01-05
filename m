From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Gajim OMEMO
Date: Thu, 05 Jan 2017 23:35:51 +0000
Message-ID: <21692.c270789721@nixpkgs.nixlore.dev>
In-Reply-To: <21692@nixpkgs.nixlore.dev>
References: <21692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21692#issuecomment-270789721
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In nixpkgs unstable there is the following build flag:

```
packageOverrides = pkgs: rec { 
     gajim = pkgs.gajim.override { enableOmemoPluginDependencies = true; };
}
```

and then everything works as expected.
