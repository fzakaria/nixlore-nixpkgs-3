From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coz: init at 0.2.0
Date: Wed, 02 Oct 2019 19:45:21 +0000
Message-ID: <68981.r296477163@nixpkgs.nixlore.dev>
In-Reply-To: <68981@nixpkgs.nixlore.dev>
References: <68981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68981#pullrequestreview-296477163
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

nit: For some reason `include/coz.h` is marked as executable in the store.

Maybe the accompanying viewer should be built as well, I don't know how useful this is without it.
