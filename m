From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_4_1: init at 4.1.0
Date: Fri, 23 Oct 2026 08:47:25 +0000
Message-ID: <576805.c6361107580@nixpkgs.nixlore.dev>
In-Reply-To: <576805@nixpkgs.nixlore.dev>
References: <576805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576805#issuecomment-6361107580
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023084725.1Z4d6p77K_82zqGwMV0XXMOQ79o_hFdrNRjzQgkw2t8@z>

most of failures are caused by removal of  Data_Get_Struct, Data_Wrap_Struct, and Data_Make_Struct

for preview release its ok to ignore
