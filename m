From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-icon-theme: init at 15.12.52
Date: Thu, 01 Mar 2018 15:43:21 +0000
Message-ID: <36142.c369632907@nixpkgs.nixlore.dev>
In-Reply-To: <36142@nixpkgs.nixlore.dev>
References: <36142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36142#issuecomment-369632907
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romildo you can use the `extraPostFetch` attribute in fetchzip to achieve this. It is a build phase that is executed before the checksum is checked.
