From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] partitionmanager,kpmcore: 3.3.{0,1} -> 4.1.0
Date: Tue, 07 May 2019 09:26:24 +0000
Message-ID: <61077.c490005626@nixpkgs.nixlore.dev>
In-Reply-To: <61077@nixpkgs.nixlore.dev>
References: <61077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61077#issuecomment-490005626
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change itself seems fine, but `partition-manager` is stuck during the opening. There's a dialog which tells that all devices are scanned and it's been for ~25min at 0%.

Is this a known problem?
