From: "Blezz-tech" <Blezz-tech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] KSystemLog crashes when launched from menu
Date: Thu, 12 Sep 2024 16:35:07 +0000
Message-ID: <80711.c2346763126@nixpkgs.nixlore.dev>
In-Reply-To: <80711@nixpkgs.nixlore.dev>
References: <80711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80711#issuecomment-2346763126
X-GitHub-Login: Blezz-tech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I start ksystemlog from file `/nix/store/3fn6gj7cdnshxgjk5xd2l3i01wy8x7xc-home-manager-path/share/applications/org.kde.ksystemlog.desktop`, error from `journalctl`

```text
сен 12 19:30:17 nixos-jenya systemd[1419]: app-org.kde.ksystemlog@d7a3be8452324c6f871fce370995f99b.service: Failed with result 'exit-code'.
сен 12 19:30:17 nixos-jenya systemd[1419]: app-org.kde.ksystemlog@d7a3be8452324c6f871fce370995f99b.service: Main process exited, code=exited, status=203/EXEC
сен 12 19:30:17 nixos-jenya (kdesu)[44534]: app-org.kde.ksystemlog@d7a3be8452324c6f871fce370995f99b.service: Failed at step EXEC spawning kdesu: No such file or directory
сен 12 19:30:17 nixos-jenya (kdesu)[44534]: app-org.kde.ksystemlog@d7a3be8452324c6f871fce370995f99b.service: Unable to locate executable 'kdesu': No such file or directory
```

If I start ksysyqfrom cli, then it starts
