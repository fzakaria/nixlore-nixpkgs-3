From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spurious "bash: hash: hashing disabled" when activating virtualenv
Date: Sun, 12 Jan 2020 17:56:04 +0000
Message-ID: <69396.c573440105@nixpkgs.nixlore.dev>
In-Reply-To: <69396@nixpkgs.nixlore.dev>
References: <69396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69396#issuecomment-573440105
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NilsIrl: It's not really silencing a symptom in this case - it's silencing a not applicable action. If you have a look at the linked PR you'll see that the traditional `virtualenv` has been doing it exactly like that. Enabling `set -h` _per default_ makes even less sense imho. But as mentioned, feel free to use that as a local workaround.
