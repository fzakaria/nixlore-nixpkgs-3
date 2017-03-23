From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current NetworkManager in `master` causes a build failure by creating/accessing /homeless-shelter
Date: Thu, 23 Mar 2017 17:55:26 +0000
Message-ID: <23928.c288807053@nixpkgs.nixlore.dev>
In-Reply-To: <23928@nixpkgs.nixlore.dev>
References: <23928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23928#issuecomment-288807053
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How would I track down where the `$HOME` creation originates from? `inotify` won't watch non-existent directory creation, `auditd` refuses to track filesystem events on `/`.
