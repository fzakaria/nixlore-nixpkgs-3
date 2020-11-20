From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.stack-data: init at 0.0.7
Date: Fri, 20 Nov 2020 07:31:45 +0000
Message-ID: <88494.c730961466@nixpkgs.nixlore.dev>
In-Reply-To: <88494@nixpkgs.nixlore.dev>
References: <88494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88494#issuecomment-730961466
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I realized `pname = "stack_data"` should have been normalized to `pname = "stack-data"` and then `repo = "stack_data"`.. Should I still fix that or leave it as it is?
