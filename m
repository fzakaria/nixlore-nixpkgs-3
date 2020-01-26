From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5{9,11,12}: better pulseaudio 13 fix, unbreak qt59
Date: Sun, 26 Jan 2020 22:03:53 +0000
Message-ID: <73773.c578548046@nixpkgs.nixlore.dev>
In-Reply-To: <73773@nixpkgs.nixlore.dev>
References: <73773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73773#issuecomment-578548046
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Qt 5.12 patch is merged upstream in Qt 5.12.6. Qt 5.9 has already been removed. I am going to remove Qt 5.11 because it is end-of-life. Therefore, I don't think this will be needed anymore.
