From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enable cgroup accounting
Date: Mon, 27 Aug 2018 22:45:31 +0000
Message-ID: <29095.c416393193@nixpkgs.nixlore.dev>
In-Reply-To: <29095@nixpkgs.nixlore.dev>
References: <29095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29095#issuecomment-416393193
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created this issue to have this enabled for netdata. So an additional PR needs to be created to enable the new option when netdata is enabled.

In addition it could be discussed to enable the option by default when a desktopManager is enabled (for desktop users). It should not be enabled by default on servers because it could have a little impact on performance.
