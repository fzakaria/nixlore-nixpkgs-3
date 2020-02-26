From: "pio2398" <pio2398@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5 activation scripts fails with unset/null XDG_CONFIG_HOME
Date: Wed, 26 Feb 2020 06:05:45 +0000
Message-ID: <80713.c591256745@nixpkgs.nixlore.dev>
In-Reply-To: <80713@nixpkgs.nixlore.dev>
References: <80713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80713#issuecomment-591256745
X-GitHub-Login: pio2398
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Elyhaka: Yes, it's solve error related to XDG_CONFIG_HOME but flatpak app still fail to launch. Starting KeePassXC result in error: The name org.freedesktop.Accounts was not provided by any .service files. Unrelated problem?
EDIT:
Yes, it's https://discourse.nixos.org/t/flatpak-error-the-name-org-freedesktop-accounts-was-not-provided-by-any-service-file/6000/8
