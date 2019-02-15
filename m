From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fujitsu Touchpad works only while ZFS supported
Date: Fri, 15 Feb 2019 14:34:54 +0000
Message-ID: <55806.c464071075@nixpkgs.nixlore.dev>
In-Reply-To: <55806@nixpkgs.nixlore.dev>
References: <55806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55806#issuecomment-464071075
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. Could you diff `lsmod` output with and without `zfs` enabled (with no other changes)? Maybe ZFS happens to pull in some driver that helps discovery of the touchpad?

Does loading the extra modules manually (instead of enabling ZFS) help?

(Just in case: I have no idea and no plan, I am just trying to locate the relevant change)
