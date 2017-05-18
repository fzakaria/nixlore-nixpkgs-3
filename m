From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confluent-kafka: init at 0.9.4
Date: Thu, 18 May 2017 06:24:09 +0000
Message-ID: <25879.c302312564@nixpkgs.nixlore.dev>
In-Reply-To: <25879@nixpkgs.nixlore.dev>
References: <25879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25879#issuecomment-302312564
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely they passed on Mac because you're running without sandbox and so setuptools was able to download the package that is needed for the tests.
