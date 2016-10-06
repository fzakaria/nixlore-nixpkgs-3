From: "DerTim1" <DerTim1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: enable module support
Date: Thu, 06 Oct 2016 09:25:30 +0000
Message-ID: <19288.c251911242@nixpkgs.nixlore.dev>
In-Reply-To: <19288@nixpkgs.nixlore.dev>
References: <19288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19288#issuecomment-251911242
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems PHP 7 has a problem with openldap+enabled-modules (compile error, causing with /usr/local/lib). Trying to analyze it...
