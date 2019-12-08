From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: disable shibboleth
Date: Sun, 08 Dec 2019 05:06:43 +0000
Message-ID: <75202.c562913450@nixpkgs.nixlore.dev>
In-Reply-To: <75202@nixpkgs.nixlore.dev>
References: <75202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75202#issuecomment-562913450
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nextcloud-client`s upstream builds their images with this option:
https://github.com/nextcloud/desktop/blob/c7299dec78303a72192e1d4d666f91fe5798eae9/.drone.yml#L25
