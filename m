From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ngrok update + update script
Date: Tue, 19 Mar 2019 07:24:04 +0000
Message-ID: <57536.c474227013@nixpkgs.nixlore.dev>
In-Reply-To: <57536@nixpkgs.nixlore.dev>
References: <57536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57536#issuecomment-474227013
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me!:

```
nix build ngrok-2 -f .
result/bin/ngrok http 80
```

The update script also works. It resulted in the same `versions.json` when I first removed `versions.json`.
