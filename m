From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udisks: 2.8.1 -> 2.8.2
Date: Thu, 14 Mar 2019 19:38:35 +0000
Message-ID: <57495.c473028180@nixpkgs.nixlore.dev>
In-Reply-To: <57495@nixpkgs.nixlore.dev>
References: <57495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57495#issuecomment-473028180
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please replace `intltool` with `gettext` and drop the `gnome-common` (and `gnome` arg), see:

https://github.com/storaged-project/udisks/blob/master/NEWS
https://github.com/storaged-project/udisks/pull/632/files
