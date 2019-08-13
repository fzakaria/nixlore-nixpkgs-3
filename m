From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standardnotes: 3.0.6 -> 3.0.15
Date: Tue, 13 Aug 2019 01:15:59 +0000
Message-ID: <60796.c520651174@nixpkgs.nixlore.dev>
In-Reply-To: <60796@nixpkgs.nixlore.dev>
References: <60796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60796#issuecomment-520651174
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot why the change wasn't made in master, but locally I've replaced 'i386' with 'i686' as I don't believe our build infrastructure will ever report `hostPlatform.system` as i386.  Just noticed since it caused a conflict when updating to latest master containing these changes.
