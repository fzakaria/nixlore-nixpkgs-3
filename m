From: "darth-malu" <darth-malu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: No EGL / GL configurations available across GPU terminals (Kitty, Ghostty, Alacritty) on Intel Broadwell
Date: Tue, 15 Dec 2026 12:35:55 +0000
Message-ID: <557626.c7735121340@nixpkgs.nixlore.dev>
In-Reply-To: <557626@nixpkgs.nixlore.dev>
References: <557626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557626#issuecomment-7735121340
X-GitHub-Login: darth-malu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zaluru That worked. I didn't clean the entirety of it though. Just the mesa_shader_cache directory within it.
I am on unstable MESA right now and it works as expected :). Thank You
