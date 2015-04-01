From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce MariaDB size
Date: Wed, 01 Apr 2015 17:21:55 +0000
Message-ID: <7114.c88563983@nixpkgs.nixlore.dev>
In-Reply-To: <7114@nixpkgs.nixlore.dev>
References: <7114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7114#issuecomment-88563983
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really sure how that directory is 261MB but we can definitely remove it. The closure size on my system is 155MB with mysql-test taking 51MB.
