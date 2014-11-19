From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcurl: Honor $SSL_CERT_FILE
Date: Wed, 19 Nov 2014 14:18:40 +0000
Message-ID: <5047.c63645793@nixpkgs.nixlore.dev>
In-Reply-To: <5047@nixpkgs.nixlore.dev>
References: <5047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5047#issuecomment-63645793
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but `CURL_CA_BUNDLE` wasn't enabled anyway. I thought if we enable it we can also remap it to the var exported by NixOS
