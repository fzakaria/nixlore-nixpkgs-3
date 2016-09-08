From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: change config-file-scan-dir from /etc to /etc/php.d
Date: Thu, 08 Sep 2016 11:00:37 +0000
Message-ID: <17922.c245563837@nixpkgs.nixlore.dev>
In-Reply-To: <17922@nixpkgs.nixlore.dev>
References: <17922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17922#issuecomment-245563837
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no build breakage due to this PR. (Not that I'd expect that, the "/etc" change is a runtime thing.) But there are a few existing package that are currently failing in master. Checked with nox-review.
