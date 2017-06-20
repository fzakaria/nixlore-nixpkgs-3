From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot create glib schema
Date: Tue, 20 Jun 2017 22:07:03 +0000
Message-ID: <26702.c309905634@nixpkgs.nixlore.dev>
In-Reply-To: <26702@nixpkgs.nixlore.dev>
References: <26702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26702#issuecomment-309905634
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the error I was getting was unrelated to where the glib schema was being installed. The [fix for my problem](https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-309905055) was to install `pkgs.gnome3.dconf` system-wide.
