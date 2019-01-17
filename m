From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gap: install libgap, add packageSet option
Date: Thu, 17 Jan 2019 08:58:19 +0000
Message-ID: <54127.c455093215@nixpkgs.nixlore.dev>
In-Reply-To: <54127@nixpkgs.nixlore.dev>
References: <54127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54127#issuecomment-455093215
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now
- fixed `gap-minimal` to actually point to the minimal version (`gap` points to standard)
- added `gap-full`
- fixed gap-libgap-compatible. Not pretty, but will soon be removed anyways (I plan to work on the sage update after this is merged)
