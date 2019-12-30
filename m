From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Default gcc to gcc9
Date: Mon, 30 Dec 2019 15:12:36 +0000
Message-ID: <68029.c569705280@nixpkgs.nixlore.dev>
In-Reply-To: <68029@nixpkgs.nixlore.dev>
References: <68029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68029#issuecomment-569705280
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Yup, that was our intention. There are still some minor packages that are failing but are difficult to fix. The maintainers have to take care of those.

Since I'm not involved in the current staging processes, when would be the best time to merge in your opinion? We wanted to do another master-merge and eval since we wanted to test if the go aarch64 build fail is finally fixed.
