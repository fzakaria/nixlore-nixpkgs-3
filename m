From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Salt: local minion (master on the same host) won't accept the RSA master PK
Date: Tue, 02 May 2017 19:18:49 +0000
Message-ID: <25434.c298733897@nixpkgs.nixlore.dev>
In-Reply-To: <25434@nixpkgs.nixlore.dev>
References: <25434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25434#issuecomment-298733897
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc me as maintainer
I believe I've run in the similar/the same issue, and last I checked I tracked it down to some issue with the dynamic loading of OpenSSL in `salt/utils/rsax931.py`. Unfortunately I wasn't able to debug it any further.
