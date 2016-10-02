From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [16.09] wayland: revert global version back to 1.9 [-> staging]
Date: Sun, 02 Oct 2016 18:24:25 +0000
Message-ID: <19168.c250986476@nixpkgs.nixlore.dev>
In-Reply-To: <19168@nixpkgs.nixlore.dev>
References: <19168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19168#issuecomment-250986476
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel If it needs wayland > 1.9, shouldn't it break at runtime if mesa is linked against wayland 1.9?
