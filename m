From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set `allowUnfree = true` by default and change name
Date: Tue, 12 Feb 2019 05:36:52 +0000
Message-ID: <55616.c462623190@nixpkgs.nixlore.dev>
In-Reply-To: <55616@nixpkgs.nixlore.dev>
References: <55616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55616#issuecomment-462623190
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that there are different contexts that use different configurations. Making sure you enabled unfree software in the correct context is easy — installation works. Making sure you have disabled unfree software in all contexts is more complicated.

(Search not working by default is indeed a legitimate bug)
