From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sd-image: FAT free /boot
Date: Tue, 02 Jul 2019 20:26:43 +0000
Message-ID: <62462.c507831800@nixpkgs.nixlore.dev>
In-Reply-To: <62462@nixpkgs.nixlore.dev>
References: <62462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62462#issuecomment-507831800
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder whether it would be possible (/ worthwhile) to remove the firmware partition from the generic sd-image but make it so that the raspberry pi derivation could override the necessary parts.
