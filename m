From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnome3.20: init at 3.20.0
Date: Thu, 02 Jun 2016 11:43:25 +0000
Message-ID: <14366.c223267857@nixpkgs.nixlore.dev>
In-Reply-To: <14366@nixpkgs.nixlore.dev>
References: <14366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14366#issuecomment-223267857
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I finally had some time to track down the issue. It was this bug that has been fixed with gnome-session 3.20.1: https://github.com/GNOME/gnome-session/commit/890a797a2b6c26e752fa74a09d9521bea913c621

Hopefully we'll have 3.20 in the next days.
