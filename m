From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Tue, 25 Mar 2014 09:40:47 +0000
Message-ID: <2020.c38545531@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38545531
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bluescreen303: if it can be split into a loadable module... perhaps we should introduce "I'm afraid of patents"-switch in nixos for such things. Most common users will want to have FAT because of USB keys and memory cards, and they are at a low risk when infringing SW patents, especially inside EU.
