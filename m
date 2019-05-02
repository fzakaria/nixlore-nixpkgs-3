From: "Dan-Theriault" <Dan-Theriault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway wants CAP_SYS_ADMIN
Date: Thu, 02 May 2019 01:44:32 +0000
Message-ID: <60692.c488531430@nixpkgs.nixlore.dev>
In-Reply-To: <60692@nixpkgs.nixlore.dev>
References: <60692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60692#issuecomment-488531430
X-GitHub-Login: Dan-Theriault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was because of `security.hideProcessInformation`.

Closing now, seems this was my mistake.
