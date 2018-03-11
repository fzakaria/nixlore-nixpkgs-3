From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] satysfi: init at 2018-03-07
Date: Sun, 11 Mar 2018 13:35:45 +0000
Message-ID: <36428.c372116072@nixpkgs.nixlore.dev>
In-Reply-To: <36428@nixpkgs.nixlore.dev>
References: <36428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36428#issuecomment-372116072
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s easy to fix these hardcoded paths at configure-time. With this change, I could compile the `math1` example from the `tests` directory (other examples fail due to missing fonts).
