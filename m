From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip broken in 17.03
Date: Sun, 06 Aug 2017 08:00:21 +0000
Message-ID: <27968.c320492148@nixpkgs.nixlore.dev>
In-Reply-To: <27968@nixpkgs.nixlore.dev>
References: <27968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27968#issuecomment-320492148
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What command did you invoke that gave this error? I cannot reproduce a failing `hplip`.

```
$ nix-build -A hplip
/nix/store/mbk32v3plldyczrywc5227msbfj75i3g-hplip-3.16.5

$ nix-build -A hplipWithPlugin
/nix/store/wbvnvvay28vj4f2v1w93msxpxvf8bcbb-hplip-3.16.5
```

This is with NixOS 17.03 at 08bc48049cd57737c3fc2e4ea991145dc7ddd7d1.
