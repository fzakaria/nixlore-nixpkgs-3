From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Teams shows blank window
Date: Wed, 06 May 2020 09:57:53 +0000
Message-ID: <87069.c624553728@nixpkgs.nixlore.dev>
In-Reply-To: <87069@nixpkgs.nixlore.dev>
References: <87069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87069#issuecomment-624553728
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No output from that. Perhaps check if there are remnants from the Flatpak version? Or `~/.local/share/applications`? Any icon-related not found sort of errors in `journalctl --user`?
