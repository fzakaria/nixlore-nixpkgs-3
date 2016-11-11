From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrading to 16.09, cannot log in with GNOME 3.
Date: Fri, 11 Nov 2016 15:11:38 +0000
Message-ID: <19269.c259978014@nixpkgs.nixlore.dev>
In-Reply-To: <19269@nixpkgs.nixlore.dev>
References: <19269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19269#issuecomment-259978014
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried removing from my home directory all GNOME-related subdirectories i could find, but this did not fix the problem.  I start suspecting that this could indeed be NixOS-specific, maybe related to user-installed packages or global configuration... (I mean, why can i log in with GNOME into one account, but not into another?)
