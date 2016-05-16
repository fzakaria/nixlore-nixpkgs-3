From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wkhtmltopdf: fix ssl bug
Date: Mon, 16 May 2016 23:19:15 +0000
Message-ID: <15443.c219576862@nixpkgs.nixlore.dev>
In-Reply-To: <15443@nixpkgs.nixlore.dev>
References: <15443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15443#issuecomment-219576862
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this PR actually disabling openssl support? Is the bug triggered when using HTTPS URLs and how does disabling SSL support fix this?
