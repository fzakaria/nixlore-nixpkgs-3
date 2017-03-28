From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] FreeType 2.7.1 and Fontconfig defaults
Date: Tue, 28 Mar 2017 14:11:55 +0000
Message-ID: <23819.c289782613@nixpkgs.nixlore.dev>
In-Reply-To: <23819@nixpkgs.nixlore.dev>
References: <23819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23819#issuecomment-289782613
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's enough to suggest the user check their hinting settings if rendering seems off and use `fc-list` to see if a font name has changed.
