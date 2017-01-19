From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gperf: 3.0.4 -> 3.1
Date: Thu, 19 Jan 2017 08:12:07 +0000
Message-ID: <21940.c273707986@nixpkgs.nixlore.dev>
In-Reply-To: <21940@nixpkgs.nixlore.dev>
References: <21940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21940#issuecomment-273707986
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for reference, the size_t switch caused some compilation problems. I switched five packages back to older gperf for now f4f8852.
