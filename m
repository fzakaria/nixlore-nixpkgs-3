From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwlwifi and Bluetooth: hci0 firmware fails to load with kernel 5.2.14
Date: Mon, 16 Sep 2019 15:27:21 +0000
Message-ID: <68770.c531828565@nixpkgs.nixlore.dev>
In-Reply-To: <68770@nixpkgs.nixlore.dev>
References: <68770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68770#issuecomment-531828565
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is missing firmware, was fixed by #65091 and probably needs backporting to 19.03
