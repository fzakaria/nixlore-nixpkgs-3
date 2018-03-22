From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iproute2's buildFlags do not reference the derivation
Date: Thu, 22 Mar 2018 16:17:58 +0000
Message-ID: <23625.c375366094@nixpkgs.nixlore.dev>
In-Reply-To: <23625@nixpkgs.nixlore.dev>
References: <23625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23625#issuecomment-375366094
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the issue of creating route tables is valid, but that there is simply no NixOS module to configure this. Shouldn't this be reopened until such a module exists?
