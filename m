From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: Export PYTHONPATH in wrapper for gunicorn processes
Date: Tue, 12 May 2020 17:36:00 +0000
Message-ID: <87620.c627488297@nixpkgs.nixlore.dev>
In-Reply-To: <87620@nixpkgs.nixlore.dev>
References: <87620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87620#issuecomment-627488297
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like this solves the issue without double-wrapping.
