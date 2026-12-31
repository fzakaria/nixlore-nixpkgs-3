From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-26.11] cmake: reserve space for Swift install names on Darwin
Date: Thu, 31 Dec 2026 16:48:33 +0000
Message-ID: <608516.r6576483875@nixpkgs.nixlore.dev>
In-Reply-To: <608516@nixpkgs.nixlore.dev>
References: <608516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608516#pullrequestreview-6576483875
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Confirmed SwiftPM (and its dependencies) built with the changes removing the install name fixes.

Reviewed-by: reckenrode <reckenrode@users.noreply.github.com>
