From: "indrajeet4192" <indrajeet4192@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_cassandra_fails_with_=E2=80=9CInvalid_yaml.=E2=80=9D_in_sta?= =?utf-8?q?ndard_configuration?=
Date: Thu, 27 Feb 2020 23:16:37 +0000
Message-ID: <31349.c592226481@nixpkgs.nixlore.dev>
In-Reply-To: <31349@nixpkgs.nixlore.dev>
References: <31349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31349#issuecomment-592226481
X-GitHub-Login: indrajeet4192
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am facing same issue. i am using cassandra on my local machine. it was working fine but when i log in into cqlsh check keyspaces and restarted cassandra, getting below error details

> CompilerOracle: inline org/apache/cassandra/utils/vint/VIntCoding.encodeVInt (JI)[B
INFO  [main] 2020-02-28 04:37:09,680 YamlConfigurationLoader.java:89 - Configuration location: file:/D:/Work/Cassandra/apache-cassandra-3.11.4/conf/cassandra.yaml
Exception (org.apache.cassandra.exceptions.ConfigurationException) encountered during startup: Invalid yaml: file:/D:/Work/Cassandra/apache-cassandra-3.11.4/conf/cassandra.yaml
 Error: null; Can't construct a java object for tag:yaml.org,2002:org.apache.cassandra.config.Config; exception=java.lang.reflect.InvocationTargetException;  in 'reader', line 10, column 1:
    cluster_name: 'Test Cluster'
    ^
Invalid yaml: file:/D:/Work/Cassandra/apache-cassandra-3.11.4/conf/cassandra.yaml
 Error: null; Can't construct a java object for tag:yaml.org,2002:org.apache.cassandra.config.Config; exception=java.lang.reflect.InvocationTargetException;  in 'reader', line 10, column 1:
    cluster_name: 'Test Cluster'
    ^
ERROR [main] 2020-02-28 04:37:09,765 CassandraDaemon.java:749 - Exception encountered during startup: Invalid yaml: file:/D:/Work/Cassandra/apache-cassandra-3.11.4/conf/cassandra.yaml
 Error: null; Can't construct a java object for tag:yaml.org,2002:org.apache.cassandra.config.Config; exception=java.lang.reflect.InvocationTargetException;  in 'reader', line 10, column 1:
    cluster_name: 'Test Cluster'
