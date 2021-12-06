From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chrome-gnome-shell: Fix missing introspection data
Date: Mon, 06 Dec 2021 21:05:33 +0000
Message-ID: <87744.c987210629@nixpkgs.nixlore.dev>
In-Reply-To: <87744@nixpkgs.nixlore.dev>
References: <87744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87744#issuecomment-987210629
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens I cannot reproduce, works for me in both Firefox and Chromium. Could you please make sure you do not have `~/.config/google-chrome/NativeMessagingHosts/org.gnome.chrome_gnome_shell.json` pointing to the old version?
