From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cheat-engine: init at 7.7.3.1
Date: Fri, 04 Dec 2026 22:02:56 +0000
Message-ID: <560244.rc4806513913@nixpkgs.nixlore.dev>
In-Reply-To: <560244.patch.31baefcd5882@nixpkgs.nixlore.dev>
References: <560244@nixpkgs.nixlore.dev> <560244.patch.31baefcd5882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560244#discussion_r4806513913
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204220256.MGiVeva-BJ9HfQi3DEviaqKxR-ZMvm0Lu3QVXV-SboM@z>

> diff --git a/pkgs/by-name/ch/cheat-engine/package.nix b/pkgs/by-name/ch/cheat-engine/package.nix

```suggestion
    license = lib.licenses.unfree;
    knownVulnerabilities = [
      "Author may include malware and adware"
    ];
```

I think it's worth putting a warning in the expression. There is definitely a better way to say this, but this should suffice.
