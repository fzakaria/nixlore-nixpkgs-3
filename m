From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add ocsigen_start
Date: Sat, 18 Mar 2017 07:58:19 +0000
Message-ID: <23487.c287523785@nixpkgs.nixlore.dev>
In-Reply-To: <23487@nixpkgs.nixlore.dev>
References: <23487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23487#issuecomment-287523785
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m talking about the packaging.

About `ocsigen-start`, there should be a convenient way to tell `eliom-distillery` where the template is.

```
$ eliom-distillery -template os.pgocaml
eliom-distillery: Not a known template name: "os.pgocaml".
```

About `ocsigen-i18n`, is it a library? does it belong to `ocaml-packages.nix`?
