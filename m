From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcachegrind: init at 16.12.3
Date: Mon, 13 Mar 2017 12:10:21 +0000
Message-ID: <23812.c286089927@nixpkgs.nixlore.dev>
In-Reply-To: <23812@nixpkgs.nixlore.dev>
References: <23812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23812#issuecomment-286089927
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok now i can fully understand the segfaults. I missed the wrapQtProgram.
