From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input methods: use GTK3_IM_MODULE_FILE
Date: Sun, 03 Apr 2016 16:41:57 +0000
Message-ID: <14417.c205008426@nixpkgs.nixlore.dev>
In-Reply-To: <14417@nixpkgs.nixlore.dev>
References: <14417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14417#issuecomment-205008426
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Good suggestion, I added a ticket [upstream](https://bugzilla.gnome.org/show_bug.cgi?id=764551).

> I agree now that the variables which are testing for NULLity should not have GTK3_ variants. It breaks the logic of these debug options, I think. Although, I'm not sure anything is harmed.

@ttuegel I can revert that if you think it is better, should I?
