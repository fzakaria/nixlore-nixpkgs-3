From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl: (48) An unknown option was passed in to libcurl
Date: Fri, 04 May 2018 12:22:33 +0000
Message-ID: <39949.c386584784@nixpkgs.nixlore.dev>
In-Reply-To: <39949@nixpkgs.nixlore.dev>
References: <39949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39949#issuecomment-386584784
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, that would look like the `curl_easy_setopt(0x2105340, 0x763e, 0, 0) = 48` call is the culprit.
