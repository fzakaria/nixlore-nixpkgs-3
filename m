From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb: 3.0.7 -> 3.2.1
Date: Wed, 27 Jan 2016 03:01:53 +0000
Message-ID: <12639.c175360646@nixpkgs.nixlore.dev>
In-Reply-To: <12639@nixpkgs.nixlore.dev>
References: <12639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12639#issuecomment-175360646
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the following tools are now exclusively part of the `mongodb-tools` package ([upstream](https://github.com/mongodb/mongo-tools)):
- `bsondump` - display BSON files in a human-readable format
- `mongoimport` - Convert data from JSON, TSV or CSV and insert them into a collection
- `mongoexport` - Write an existing collection to CSV or JSON format
- `mongodump`/`mongorestore` - Dump MongoDB backups to disk in .BSON format, or restore them to a live database
- `mongostat` - Monitor live MongoDB servers, replica sets, or sharded clusters
- `mongofiles` - Read, write, delete, or update files in GridFS
- `mongooplog` - Replay oplog entries between MongoDB servers
- `mongotop` - Monitor read/write activity on a mongo server
