From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] MythTV 29.1 -> 30.0
Date: Sun, 25 Aug 2019 23:10:26 +0000
Message-ID: <67191.c524672148@nixpkgs.nixlore.dev>
In-Reply-To: <67191@nixpkgs.nixlore.dev>
References: <67191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67191#issuecomment-524672148
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that building fails on my intel-only system due to xnvctrl not being present. Is it correct that this would too happen on a nvidia system because the building is done inside a sandbox?

If yes maybe I should just disable xnvctrl by default.

Update: Shouldn't fail on an nvidia system if the driver is loaded as buildInputs on an nvidia system right?
