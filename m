From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin.dde-file-manager: init at 4.8.6.2
Date: Mon, 13 May 2019 10:51:39 +0000
Message-ID: <61366.c491774309@nixpkgs.nixlore.dev>
In-Reply-To: <61366@nixpkgs.nixlore.dev>
References: <61366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61366#issuecomment-491774309
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the mime lookup by searching in directories from `$XDG_DATA_DIRS`, and added some debug information.
