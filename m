From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-manager: fix argument handling of sddm
Date: Sat, 22 Apr 2017 19:29:09 +0000
Message-ID: <23264.c296395968@nixpkgs.nixlore.dev>
In-Reply-To: <23264@nixpkgs.nixlore.dev>
References: <23264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23264#issuecomment-296395968
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted this on the 17.03 branch because it breaks slim: 99dfb6dce37edcd1db7cb85c2db97089d9d5f442.
