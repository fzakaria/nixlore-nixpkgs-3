From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: init at 1.1.5
Date: Wed, 22 Jan 2020 00:29:23 +0000
Message-ID: <75210.c576951747@nixpkgs.nixlore.dev>
In-Reply-To: <75210@nixpkgs.nixlore.dev>
References: <75210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75210#issuecomment-576951747
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I cherry-picked the pkg-config from libtgvoip upstream and removed a couple of minor patches. I left system-tray-icon.patch, because I really want people to be able to have an icon from the system theme in the tray.

Note: Since i'm not a native speaker, I apologize if my communication is rather too direct or in any way inappropriate.
