From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] guvcview: fix gsettings filechooser errors
Date: Mon, 06 Apr 2020 22:03:52 +0000
Message-ID: <84449.r388650652@nixpkgs.nixlore.dev>
In-Reply-To: <84449@nixpkgs.nixlore.dev>
References: <84449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84449#pullrequestreview-388650652
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In `qstopmotion` you should instead use the qt specific deriver `mkDerivation`, which automatically adds the hook.
