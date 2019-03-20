From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-6.1.5.2 is broken (fails to open any files)
Date: Wed, 20 Mar 2019 15:52:37 +0000
Message-ID: <57957.c474897276@nixpkgs.nixlore.dev>
In-Reply-To: <57957@nixpkgs.nixlore.dev>
References: <57957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57957#issuecomment-474897276
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>As for uploading test case, even converting an empty file with unicode in it to ODT fails:

1. Thanks for the test script

2.
>$ touch 'name with цырылиц.txt'
>$ libreoffice --headless --convert-to odt 'name with цырылиц.txt'

Works for me (and my initial test was by conincidence with a file with a name in Russian)

3. Do I understand correctly that a freshly created user with a en_US.UTF-8 locale gets the same problem?
