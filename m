From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piwik: 3.1.1 -> 3.2.1
Date: Sat, 09 Dec 2017 11:39:33 +0000
Message-ID: <32501.r82323664@nixpkgs.nixlore.dev>
In-Reply-To: <32501@nixpkgs.nixlore.dev>
References: <32501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32501#pullrequestreview-82323664
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Piwik only supports & update the most recent minor version, so this should be backported. (It was an oversight on my side that 3.2 has not been backported.)

The updater should handle this just fine, especially as there were no database changes from 3.1.1 to 3.2 and to 3.2.1.

Reviewed-by: florianjacob <florianjacob@users.noreply.github.com>
