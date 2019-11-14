From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbis-open: init at 9.1.0
Date: Thu, 14 Nov 2019 05:53:47 +0000
Message-ID: <73282.c553736741@nixpkgs.nixlore.dev>
In-Reply-To: <73282@nixpkgs.nixlore.dev>
References: <73282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73282#issuecomment-553736741
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lwsmd` is main daemon. It would start without link error but provide nothing yet.
Next PR come with the systemd service with initialization script and NixOS options that unlock its features. It works well with production AD.
To test its functionality, you need a working Windows server, though.
