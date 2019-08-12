From: "totten" <totten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mysql80: init at 8.0.17
Date: Mon, 12 Aug 2019 22:40:02 +0000
Message-ID: <65221.c520621240@nixpkgs.nixlore.dev>
In-Reply-To: <65221@nixpkgs.nixlore.dev>
References: <65221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65221#issuecomment-520621240
X-GitHub-Login: totten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks nicer!

I did a local sniff test with the latest revision - built on OSX, launched `mysqld` manually,  connected with `mysql`, and created a dummy DB+table. That all went well. 👍
