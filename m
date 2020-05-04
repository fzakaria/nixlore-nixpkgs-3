From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia_x11 uses non-standard ICD filename
Date: Mon, 04 May 2020 20:10:35 +0000
Message-ID: <86620.c623679718@nixpkgs.nixlore.dev>
In-Reply-To: <86620@nixpkgs.nixlore.dev>
References: <86620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86620#issuecomment-623679718
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixGL seems to rely on the current path [1] so the update would actually break it.

[1] https://github.com/guibou/nixGL/commit/a02035314b3bfcea855f465bf7ff0ad0e4a665f1
