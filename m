From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapysdr: fix modules-directory for extraPackages
Date: Sat, 05 Jan 2019 15:39:37 +0000
Message-ID: <53051.c451665523@nixpkgs.nixlore.dev>
In-Reply-To: <53051@nixpkgs.nixlore.dev>
References: <53051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53051#issuecomment-451665523
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@betaboon You are right. It does not work without the wrapper. It found somehow the modules from my local installation. I would recommend to implement timokau's suggestion (see my source comment).
