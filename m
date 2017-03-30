From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radeon-profile: init at 20161221
Date: Thu, 30 Mar 2017 12:59:59 +0000
Message-ID: <24359.c290403138@nixpkgs.nixlore.dev>
In-Reply-To: <24359@nixpkgs.nixlore.dev>
References: <24359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24359#issuecomment-290403138
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is not built from source, is that correct?

To make it work, you must at least use `makeQtWrapper`; see the Nixpkgs manual for details.
